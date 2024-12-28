From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] arpack: use openblas on darwin; fix build; enable eigen
Date: Sat, 28 Dec 2024 04:28:18 +0000
Message-ID: <367594.c2564170809@nixpkgs.nixlore.dev>
In-Reply-To: <367594@nixpkgs.nixlore.dev>
References: <367594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367594#issuecomment-2564170809
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>          83 - issue401_tst (Failed)
>          84 - issue215_tst (Failed)
> ```

ok -- `enableParallelChecking = false;` fixes these.
