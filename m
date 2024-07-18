From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Thu, 18 Jul 2024 20:58:39 +0000
Message-ID: <325857.c2237568708@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2237568708
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to confirm that the last test printed seems to vary:

```
  Passed Clz_V_2S_4S(uint.MinValue,1,ulong.MaxValue,315169952998864231UL,1) [48 ms]
  Passed Clz_V_2S_4S(uint.MinValue,uint.MinValue,ulong.MaxValue,244065777259583624UL,1) [11 ms]
The active test run was aborted. Reason: Test host process crashed
```
