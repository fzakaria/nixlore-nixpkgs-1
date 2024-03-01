From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SearXNG service: Categories are always alphabetically sorted
Date: Fri, 01 Mar 2024 23:56:04 +0000
Message-ID: <292648.c1974097784@nixpkgs.nixlore.dev>
In-Reply-To: <292648@nixpkgs.nixlore.dev>
References: <292648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292648#issuecomment-1974097784
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The categories should be in the order they are specified in the config file.

Are you sure this is the intended effect? AFAIK the objects in JSON are unordered, so it shouldn't matter in which order you write the name/value pairs.
