From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: include the systemd user unit
Date: Sat, 21 Sep 2024 18:58:19 +0000
Message-ID: <340874.c2365288384@nixpkgs.nixlore.dev>
In-Reply-To: <340874@nixpkgs.nixlore.dev>
References: <340874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340874#issuecomment-2365288384
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we may need to add an explicit wantedBy actually, since our nix code to generate etc doesn't look at the install section.

Looks like it does automatically add WantedBy (without any involvement from the module)

![image](https://github.com/user-attachments/assets/d3efde29-7193-4edd-940a-dea9232b8fa2)

But it doesn't hurt to override it anyway
