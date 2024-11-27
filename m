From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.noisereduce: init at 3.0.2
Date: Wed, 27 Nov 2024 07:31:48 +0000
Message-ID: <359500.r2464082595@nixpkgs.nixlore.dev>
In-Reply-To: <359500@nixpkgs.nixlore.dev>
References: <359500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359500#pullrequestreview-2464082595
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream also has [tests](https://github.com/timsainb/noisereduce/blob/v3.0.2/test_reduction.py). If they are not part of the PyPI releases, please consider to switch to the source from GitHub as the releases are [tagged](https://github.com/timsainb/noisereduce/tags).

`torch` is an [extra](https://github.com/timsainb/noisereduce/blob/v3.0.2/setup.py#L26) requirement.

```
  optional-dependencies = {
    PyTorch = [ torch ];
  };
```
