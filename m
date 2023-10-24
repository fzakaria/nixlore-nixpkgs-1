From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] livebook: add systemd user service and test
Date: Tue, 24 Oct 2023 20:58:05 +0000
Message-ID: <263188.c1778026916@nixpkgs.nixlore.dev>
In-Reply-To: <263188@nixpkgs.nixlore.dev>
References: <263188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263188#issuecomment-1778026916
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@h7x4 Using `mkEnableOption` with a note looks bad because it adds a trailing dot.  I'll change it back to `mkOption` (and keep the note).

![image](https://github.com/NixOS/nixpkgs/assets/2588/09dc21c3-21fd-4e0a-8d22-de653448c923)
