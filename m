From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mangayomi: init at 0.3.55
Date: Sun, 20 Oct 2024 16:57:03 +0000
Message-ID: <286512.c2425118638@nixpkgs.nixlore.dev>
In-Reply-To: <286512@nixpkgs.nixlore.dev>
References: <286512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286512#issuecomment-2425118638
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. I have been trying to get the build working, see https://github.com/Daru-san/Snowpkgs/pull/14.
The issues preventing it from building all seemed to be outdated dependencies and now it mostly builds, until this point:
```
mangayomi> [        ] [   +9 ms] Failed obtaining PRETTY_NAME for Linux: PathNotFoundException: Cannot open file, path = '/usr/lib/os-release' (OS Error: No such file or directory, errno = 2)
```

Still searching for a solution, but I wanted to know if I could get any help in finding it.
