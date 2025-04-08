From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Tue, 08 Apr 2025 18:09:31 +0000
Message-ID: <392544.c2787283049@nixpkgs.nixlore.dev>
In-Reply-To: <392544@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#issuecomment-2787283049
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> 71/77 Test #75: testopt_algo27_obj1 ..............Subprocess aborted***Exception:   0.12 sec
> *** buffer overflow detected ***: terminated
 ```
 welp, time to file an issue upstream.
