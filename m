From: "raspher" <raspher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tetragon: init at 0.11.0
Date: Sun, 04 Feb 2024 12:10:26 +0000
Message-ID: <286147.c1925727950@nixpkgs.nixlore.dev>
In-Reply-To: <286147@nixpkgs.nixlore.dev>
References: <286147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286147#issuecomment-1925727950
X-GitHub-Login: raspher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package builded on x86_64-linux with `nixpkgs-review pr X`, executables are present, but i've problem running `tetragon`.
```
time="2024-02-04T13:06:32+01:00" level=fatal msg="Failed to start tetragon" error="tetragon, aborting could not find BPF programs: sensor program \"bpf_exit.o\" can not be found"
```

[full log](https://gist.github.com/raspher/7a72c5fb643fe408618159a885370de5)
