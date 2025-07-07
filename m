From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victorialogs: 1.24.0 -> 1.25.0
Date: Mon, 07 Jul 2025 21:28:09 +0000
Message-ID: <423260.c3046570705@nixpkgs.nixlore.dev>
In-Reply-To: <423260@nixpkgs.nixlore.dev>
References: <423260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423260#issuecomment-3046570705
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, i guess the version is now okay as far as i can tell. 
Tested locally against a setup with journald-upload proxied via vlagent (to allow basic authentication) [i am considering upstreaming those changes also, but basically a copy how vmagent works].

Be aware of https://github.com/VictoriaMetrics/VictoriaLogs/issues/409 which results in `victoria-logs -version` not showing a version and journal having a version dummy.

edit:
The `-version` issue is solved by the latest push, its now showing a proper version
