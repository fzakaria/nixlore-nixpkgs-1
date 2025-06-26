From: "bwolf" <bwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Thu, 26 Jun 2025 14:45:39 +0000
Message-ID: <419838.c3008755530@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3008755530
X-GitHub-Login: bwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood. That is clear. What I don't see is how that fixes my machine, which is still br0ken. 

```
Jun 26 16:41:51 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: Dumping IP State Completed
Jun 26 16:41:51 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: ring gfx_0.0.0 timeout, signaled seq=720, emitted seq=722
Jun 26 16:41:51 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: Process information: process chromium pid 6022 thread chromium:cs0 pid 6052
Jun 26 16:41:51 kazuki kernel: amdgpu 0000:11:00.0: amdgpu: GPU reset begin!
```

But maybe that is my fault. I promise that I will compare my configuration (borked) against my working machine and report back. Thanks.
