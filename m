From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add Chirpstack packages
Date: Wed, 04 Sep 2024 08:27:00 +0000
Message-ID: <298209.r2279357417@nixpkgs.nixlore.dev>
In-Reply-To: <298209@nixpkgs.nixlore.dev>
References: <298209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298209#pullrequestreview-2279357417
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to consider removing the `with lib;` statements from `meta` attributes.
