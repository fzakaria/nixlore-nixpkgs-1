From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apkeditor: init at 1.4.1
Date: Fri, 25 Oct 2024 06:23:34 +0000
Message-ID: <349470.rc1816071001@nixpkgs.nixlore.dev>
In-Reply-To: <349470.rc1816050440@nixpkgs.nixlore.dev>
References: <349470@nixpkgs.nixlore.dev> <349470.rc1816050440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349470#discussion_r1816071001
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apkeditor-bin/package.nix b/pkgs/by-name/ap/apkeditor-bin/package.nix

The pre-compiled version is different from the from-source version in that it uses the binary libraries in the repo while the from-source version compiles those binary libraries from their original source. I cannot know what is the version of the libraries that the pre-compiled release use, so one of them may have bugs that the other one does not have.
