From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: build in hydra
Date: Fri, 04 Apr 2025 13:36:13 +0000
Message-ID: <396026.c2778754765@nixpkgs.nixlore.dev>
In-Reply-To: <396026@nixpkgs.nixlore.dev>
References: <396026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396026#issuecomment-2778754765
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt if I drop `-bin`s from the PR, would the remaining `firefox` change be acceptable? If not, do you know of any other way to make sure wrapper is not broken by changes in one of wrapper dependencies?
