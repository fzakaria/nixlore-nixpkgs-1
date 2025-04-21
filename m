From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcv-rack: 2.6.0 -> 2.6.6; add darwin support; modernize
Date: Mon, 21 Apr 2025 13:38:27 +0000
Message-ID: <332358.r2781259534@nixpkgs.nixlore.dev>
In-Reply-To: <332358@nixpkgs.nixlore.dev>
References: <332358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332358#pullrequestreview-2781259534
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `nixpkgs-review pr 332358` on a `x86_64-linux`.

- Build OK
- Execution NOK?

```
[nix-shell:~/.cache/nixpkgs-review/pr-332358]$ ./results/vcv-rack-x86_64-linux/bin/Rack
```

I have this popup with no (or invisible) text at start

![image](https://github.com/user-attachments/assets/2441f345-4b52-4147-9b2f-db938fe00510)

It seems font rendering it completely broken

![image](https://github.com/user-attachments/assets/87ad1f24-5025-425c-bb9b-8d0b53119320)
![image](https://github.com/user-attachments/assets/0c3eefbc-a506-4c54-aa2d-ccc6f5611bc4)

Here, comparing this with 2.6.0:

![image](https://github.com/user-attachments/assets/f682dca0-a355-4ce5-b46b-c87c474a1319)
