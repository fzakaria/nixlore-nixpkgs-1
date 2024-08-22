From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: coder
Date: Thu, 22 Aug 2024 00:59:06 +0000
Message-ID: <266037.c2303368582@nixpkgs.nixlore.dev>
In-Reply-To: <266037@nixpkgs.nixlore.dev>
References: <266037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266037#issuecomment-2303368582
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just built this on Darwin without issues, but I am not sure why it is not being evaluated on Hydra anymore.

```
[{"drvPath":"/nix/store/1vzyz4mh0npxlqnpkskvnx8mzc8xx7vg-coder-2.13.4.drv","outputs":{"out":"/nix/store/klzmxpxxd42zi65khr5ldpwbrbf7hpsm-coder-2.13.4"},"startTime":1724288168,"stopTime":1724288171}]
```
