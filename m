From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hare: refactor `harePackages` into `hareThirdParty`
Date: Thu, 30 Nov 2023 23:05:58 +0000
Message-ID: <269946.c1834697098@nixpkgs.nixlore.dev>
In-Reply-To: <269946@nixpkgs.nixlore.dev>
References: <269946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269946#issuecomment-1834697098
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's already a PR for adding one of Hare's library[1]. Moreover, I was
thinking of adding libraries, e. g., hare-toml[2], after this PR was
merged.

However, after your point, I've started wondering: Would there be a 
problem if I transformed this PR into not only the`harePackages`
refactor but also the addition of one of its libraries?
By doing so, there would not be an empty set and such addition would
serve as an example for the addition of future libraries.

[1]: https://github.com/NixOS/nixpkgs/pull/268982
[2]: https://codeberg.org/lunacb/hare-toml
