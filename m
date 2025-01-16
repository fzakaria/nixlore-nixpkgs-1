From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Envision is missing packages
Date: Thu, 16 Jan 2025 23:55:39 +0000
Message-ID: <358664.c2597145682@nixpkgs.nixlore.dev>
In-Reply-To: <358664@nixpkgs.nixlore.dev>
References: <358664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358664#issuecomment-2597145682
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a lot of these dependencies should have been added with:

```
      pkgs.wivrn.buildInputs
      ++ pkgs.wivrn.nativeBuildInputs
```

I don't know why they haven't been, and I need to investigate that. For the time being, I'll manually add all the missing deps. Again.
