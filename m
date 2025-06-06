From: "wgordon17" <wgordon17@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vllm
Date: Fri, 06 Jun 2025 16:41:01 +0000
Message-ID: <413831.c2949835522@nixpkgs.nixlore.dev>
In-Reply-To: <413831@nixpkgs.nixlore.dev>
References: <413831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413831#issuecomment-2949835522
X-GitHub-Login: wgordon17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ooJaan using

```
nixpkgs.config.cudaSupport = true;
environment.systemPackages = [
    pkgs.vllm
];
```

Is at least _attempting_ to build now (however, I can't seem to get past it freezing on `rustc --crate-name rustls`, but I think that's more of an issue of low compute resources than something _actually_ wrong in the `vllm` package).

Is this resolved for you now?
