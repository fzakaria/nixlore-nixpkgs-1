From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golem: init at 1.0.26
Date: Tue, 05 Nov 2024 17:19:40 +0000
Message-ID: <344289.c2457756186@nixpkgs.nixlore.dev>
In-Reply-To: <344289@nixpkgs.nixlore.dev>
References: <344289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344289#issuecomment-2457756186
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is what they do upstream:
> > https://github.com/golemcloud/golem/blob/b861a50c1a9bcab8a45eec4ad70acb9ac59802e1/Makefile.toml#L395-L400
> 
> We don't use this Makefile ? If not then yes, we could patch it. However I hope it doesn't have to be replaced in many Cargo.toml. Let's hope only doing it in the main one is enough. Maybe use `substituteInPlace` for that.

When I subsitute the version to something != 0.0.0,  makes the lockfile invalid. Is there no way around this? I could probably patch the binary
