From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mythtv: Metadata lookup scripts not provided
Date: Wed, 03 Dec 2025 20:15:51 +0000
Message-ID: <403460.c3608664895@nixpkgs.nixlore.dev>
In-Reply-To: <403460@nixpkgs.nixlore.dev>
References: <403460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403460#issuecomment-3608664895
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, looks like that could be it.

From https://hydra.nixos.org/build/313854010/nixlog/1:

```
WARNING: disabling Python bindings; missing Python 3.8 or greater
WARNING: disabling Python bindings; missing MySQLdb
WARNING: disabling Python bindings; missing lxml
WARNING: disabling Python bindings; missing requests
```

Should be easy to fix I think, but out of time right now.
