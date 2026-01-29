From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relagit: init at 0.16.11
Date: Thu, 29 Jan 2026 16:34:25 +0000
Message-ID: <400061.rc2742531031@nixpkgs.nixlore.dev>
In-Reply-To: <400061.rc2742450357@nixpkgs.nixlore.dev>
References: <400061@nixpkgs.nixlore.dev> <400061.rc2742450357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400061#discussion_r2742531031
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relagit/package.nix b/pkgs/by-name/re/relagit/package.nix

you're right, it should be

```suggestion
    description = "Elegant solution to graphical version control";
```
