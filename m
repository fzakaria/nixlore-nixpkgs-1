From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Tue, 29 Apr 2025 06:53:04 +0000
Message-ID: <402086.c2837680011@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2837680011
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

quite tough to fix the issue on mac. dozens of tests are failing.
I find this recurring error though 
```
java.lang.NoClassDefFoundError: Could not initialize class org.pkl.core.runtime.VmUtils
```

https://github.com/apple/pkl/issues/988
