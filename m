From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] khal: 0.11.3 -> 0.13.0
Date: Mon, 14 Apr 2025 20:06:48 +0000
Message-ID: <397896.c2802864567@nixpkgs.nixlore.dev>
In-Reply-To: <397896@nixpkgs.nixlore.dev>
References: <397896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397896#issuecomment-2802864567
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`khal` now released 0.12.0, but that [updated the pyproject.toml](https://github.com/pimutils/khal/compare/v0.11.4...v0.12.0#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711R9-R10) for [PEP639](https://peps.python.org/pep-0639/), for which at least `setuptools` 0.77.0 is needed, which is currently on 0.75.x on `master`, so I think it still makes sense to update to 0.11.4 in the meantime.
The update to 0.12.0 will then just be a simple bump, I tested that locally with an updated setuptools.
Edit: there's even 0.13.0 now, which makes the icalendar pin obsolete, so the next update will have to remove that. Waiting for setuptools 0.77.0 is necessary anyways
