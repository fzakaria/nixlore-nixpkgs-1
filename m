From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [24.05] prometheus-pgbouncer-exporter: 0.8.0 -> 0.9.0, fix secrets handling
Date: Tue, 10 Sep 2024 06:50:15 +0000
Message-ID: <340868.c2339811734@nixpkgs.nixlore.dev>
In-Reply-To: <340868@nixpkgs.nixlore.dev>
References: <340868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340868#issuecomment-2339811734
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After consulting a member of the NixOS security team we came to the conclusion that the breaking change here is OK since it's caught at evaluation time with instructions on what to do.

The `connectionStringFile` option still has the potential of leaking secrets to non-privileged users. A detailed advisory will follow when the fixes hit the channels.
