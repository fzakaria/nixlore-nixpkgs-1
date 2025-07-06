From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] amulet-map-editor: init at 0.10.44
Date: Sun, 06 Jul 2025 14:06:04 +0000
Message-ID: <405548.c3041713019@nixpkgs.nixlore.dev>
In-Reply-To: <405548@nixpkgs.nixlore.dev>
References: <405548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405548#issuecomment-3041713019
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is, uh, not how it works

I guess it really is time for [`lib.licenses.illegal`](https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2855478207) to be a thing then 😅

> It feels like an unspoken agreement that the repositories _should be_ in their custom Polyform Shield fork

I think they also all signed a CLA. Not a lawyer but judging from its wording they are able to just change licenses to their heart's content once a contributor has signed the CLA:

> In summary, agreeing to this allows us to use, modify, redistribute and re-license your contribution

Longer clause
Subject to the terms and conditions of this Agreement, You hereby grant to Us a worldwide, royalty-free, NON-exclusive, perpetual and irrevocable (except as stated in Section 8.2) license, with the right to transfer an unlimited number of non-exclusive licenses or to grant sublicenses to third parties, under the Copyright covering the Contribution to use the Contribution by all means, including, but not limited to:

    publish the Contribution,
    modify the Contribution,
    prepare derivative works based upon or containing the Contribution and/or to combine the Contribution with other Materials,
    reproduce the Contribution in original or modified form,
    distribute, to make the Contribution available to the public, display and publicly perform the Contribution in original or modified form.

Looks like they started using `CLAassistant` since https://github.com/Amulet-Team/Amulet-Map-Editor/pull/530 though (May 2022), so there exist some changes prior that are not "MIT-able", most notably [ALTB0ne](https://github.com/Amulet-Team/Amulet-Map-Editor/commits?author=ALTB0ne)'s (translations) and [naor2013](https://github.com/Amulet-Team/Amulet-Map-Editor/commits?author=naor2013)'s (a couple minor features) ...

If you want to see for yourself, I got this info from [the github insights page](https://github.com/Amulet-Team/Amulet-Map-Editor/graphs/contributors?selectedMetric=additions&from=11%2F11%2F2019&to=5%2F28%2F2022)
