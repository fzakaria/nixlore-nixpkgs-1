From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] home-assistant-custom-components.garmin_connect: init at unstable-2024-08-31
Date: Sat, 31 Aug 2024 08:37:40 +0000
Message-ID: <338572.c2322829839@nixpkgs.nixlore.dev>
In-Reply-To: <338572@nixpkgs.nixlore.dev>
References: <338572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338572#issuecomment-2322829839
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works as expected, except I had to use `python312Packages` instead of `python3Packages` to import the `propagatedBuildInputs`.

@mweinelt what to do about this?
