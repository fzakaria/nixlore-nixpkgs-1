From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] feishin: 0.10.1 -> 0.11.1
Date: Wed, 16 Oct 2024 15:38:17 +0000
Message-ID: <347725.c2417205392@nixpkgs.nixlore.dev>
In-Reply-To: <347725@nixpkgs.nixlore.dev>
References: <347725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347725#issuecomment-2417205392
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the explanation @jlbribeiro 

> With this said, do you find this to be a blocker?

No, it's just that I didn't think there was any real use in keeping the intermediate commits before, but doing it for the purpose of pinning versions is certainly a valid point.

> If there's a technical reason this is not recommended, I'll squash from now on.

Personally, I think it's more of a matter of when to do this, as it doesn't always make sense to keep the intermediate versions. For example, I wouldn't imagine somebody choosing to pin `0.11.0` over `0.11.1` as the latter only adds fixes to the former and doesn't break functionality.

That said, I don't think keeping the commits will be a problem.
