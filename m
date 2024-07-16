From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyssa: init at 0-unstable-2024-06-01
Date: Tue, 16 Jul 2024 00:37:02 +0000
Message-ID: <317793.c2229741113@nixpkgs.nixlore.dev>
In-Reply-To: <317793@nixpkgs.nixlore.dev>
References: <317793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317793#issuecomment-2229741113
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Getting this output, it seems there is something missing, but I can't seem to find out what...
> 
> ```
> *** buffer overflow detected ***: terminated
> fish: Job 1, 'bash -c result/bin/lyssa' terminated by signal SIGABRT (Abort)
> ```

@Daru-san Maybe try to add `hardeningDisable = [ "all" ];`?
