From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.torchrl: init at 0.2.1
Date: Tue, 23 Jan 2024 09:17:20 +0000
Message-ID: <275195.c1905624220@nixpkgs.nixlore.dev>
In-Reply-To: <275195@nixpkgs.nixlore.dev>
References: <275195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275195#issuecomment-1905624220
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vmoens Removing `torchsnapshot` from the test environment leads to some tests failing with:
```
ImportError: torchsnapshot not found, but the backend points to this library. Consider installing torchsnapshot or choose another backend (available backends: ['torch', 'torchsnapshot'])
```

Is there a way to set the backend to `torch` ? Should I simply ignore those tests ?
