From: "Tommimon" <Tommimon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Thu, 22 May 2025 09:01:45 +0000
Message-ID: <409441.c2900447735@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2900447735
X-GitHub-Login: Tommimon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you post the output of `free -h`?

Before ever running `cosmic-screenshot`:
```
               total        used        free      shared  buff/cache   available
Mem:            15Gi       3,1Gi        10Gi       265Mi       2,0Gi        12Gi
Swap:             0B          0B          0B
```

After `cosmic-screenshot` crash:
```
               total        used        free      shared  buff/cache   available
Mem:            15Gi       3,0Gi        10Gi       264Mi       2,3Gi        12Gi
Swap:             0B          0B          0B
```
