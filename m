From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.vdiffr: fixed build
Date: Fri, 23 Feb 2024 22:05:03 +0000
Message-ID: <289293.r1899014374@nixpkgs.nixlore.dev>
In-Reply-To: <289293@nixpkgs.nixlore.dev>
References: <289293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289293#pullrequestreview-1899014374
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built successfully and tested functionality. LGTM!
```
> plot(cars$speed, cars$dist)
> pl <- recordPlot()
> vdiffr::write_svg(pl, "test.svg")
> readLines("test.svg") |> tail(20) |> cat(sep = "\n")
<line x1='59.04' y1='493.09' x2='59.04' y2='75.47' style='stroke-width: 0.75;' />
<line x1='59.04' y1='493.09' x2='51.84' y2='493.09' style='stroke-width: 0.75;' />
<line x1='59.04' y1='423.49' x2='51.84' y2='423.49' style='stroke-width: 0.75;' />
<line x1='59.04' y1='353.88' x2='51.84' y2='353.88' style='stroke-width: 0.75;' />
<line x1='59.04' y1='284.28' x2='51.84' y2='284.28' style='stroke-width: 0.75;' />
<line x1='59.04' y1='214.68' x2='51.84' y2='214.68' style='stroke-width: 0.75;' />
<line x1='59.04' y1='145.07' x2='51.84' y2='145.07' style='stroke-width: 0.75;' />
<line x1='59.04' y1='75.47' x2='51.84' y2='75.47' style='stroke-width: 0.75;' />
<text transform='translate(41.76,493.09) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='6.67px' lengthAdjust='spacingAndGlyphs'>0</text>
<text transform='translate(41.76,423.49) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='13.35px' lengthAdjust='spacingAndGlyphs'>20</text>
<text transform='translate(41.76,353.88) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='13.35px' lengthAdjust='spacingAndGlyphs'>40</text>
<text transform='translate(41.76,284.28) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='13.35px' lengthAdjust='spacingAndGlyphs'>60</text>
<text transform='translate(41.76,214.68) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='13.35px' lengthAdjust='spacingAndGlyphs'>80</text>
<text transform='translate(41.76,145.07) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='20.02px' lengthAdjust='spacingAndGlyphs'>100</text>
<text transform='translate(41.76,75.47) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='20.02px' lengthAdjust='spacingAndGlyphs'>120</text>
<polygon points='59.04,502.56 689.76,502.56 689.76,59.04 59.04,59.04 ' style='stroke-width: 0.75; fill: none;' />
<text x='374.40' y='557.28' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='62.06px' lengthAdjust='spacingAndGlyphs'>cars$speed</text>
<text transform='translate(12.96,280.80) rotate(-90)' text-anchor='middle' style='font-size: 12.00px; font-family: sans;' textLength='48.03px' lengthAdjust='spacingAndGlyphs'>cars$dist</text>
</g>
</svg>

```

Reviewed-by: Kupac <Kupac@users.noreply.github.com>
