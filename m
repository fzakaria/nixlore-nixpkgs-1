From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amber-lang: init at 0.3.1-alpha
Date: Thu, 23 May 2024 05:06:08 +0000
Message-ID: <313774.rc1610982616@nixpkgs.nixlore.dev>
In-Reply-To: <313774.rc1610637068@nixpkgs.nixlore.dev>
References: <313774@nixpkgs.nixlore.dev> <313774.rc1610637068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313774#discussion_r1610982616
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amber-lang/bash-path.patch b/pkgs/by-name/am/amber-lang/bash-path.patch
> @@ -0,0 +1,146 @@
> [...]
> ++            .wait()
> ++            .unwrap();
> +     }
> +
> +     #[allow(dead_code)]
> +     pub fn test_eval(&mut self) -> Result<String, Message> {
> +         self.compile().map_or_else(Err, |(_, code)| {
> +             let child = Command::new("/bin/bash")

I removed this patch in the latest push
