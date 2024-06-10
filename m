From: "hbjydev" <hbjydev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grafana-alloy: add NixOS module
Date: Mon, 10 Jun 2024 11:17:23 +0000
Message-ID: <318306.c2158066809@nixpkgs.nixlore.dev>
In-Reply-To: <318306@nixpkgs.nixlore.dev>
References: <318306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318306#issuecomment-2158066809
X-GitHub-Login: hbjydev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli it's not for journal, it's because adm has read access to most of /var/log, so it opens up syslog and stuff. I'd like to avoid removing groups from the user if it's not necessary personally.
