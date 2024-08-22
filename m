From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ryujinx hangs intermittently during testing
Date: Thu, 22 Aug 2024 19:57:11 +0000
Message-ID: <325857.c2305525493@nixpkgs.nixlore.dev>
In-Reply-To: <325857@nixpkgs.nixlore.dev>
References: <325857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325857#issuecomment-2305525493
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Experienced a freeze after the following tests:
```
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,217020518514230019UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,289360691352306692UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,506381209866536711UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,578721382704613384UL) [6 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,723401728380766730UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,868082074056920076UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,940422246894996749UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,1012762419733073422UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,1085102592571150095UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,1157442765409226768UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,1302123111085380114UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,1663823975275763479UL) [3 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,1736164148113840152UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,1808504320951916825UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,2025524839466146844UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,2170205185142300190UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,2242545357980376863UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,2314885530818453536UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,2531906049332683555UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,2821266740684990247UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,2893606913523066920UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,2965947086361143593UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,3038287259199220266UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,3182967604875373612UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,3255307777713450285UL) [1 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,uint.MinValue,5896004267694205759UL,3327647950551526958UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,3399988123389603631UL) [2 ms]
ryujinx>   Passed Cnt_V_8B(uint.MinValue,1,5896004267694205759UL,3472328296227680304UL) [1 ms]
```

no errors, I just left `nixpkgs-review` running overnight and woke up to find `ryujinx` has been building for 10+ hours.
