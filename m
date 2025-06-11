From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Wed, 11 Jun 2025 20:56:49 +0000
Message-ID: <403645.r2918681826@nixpkgs.nixlore.dev>
In-Reply-To: <403645@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#pullrequestreview-2918681826
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The implementation looks good and I agree with the approach.

The following things are IMHO tbd to merge:

* check if we can trivially apply a bunch of hardening settings to postgresql-setup
* add a note to the release notes
* replace target in new modules (a quick grep gives me lasuite-docs & mealie).

Thanks for your work here!
