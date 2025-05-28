From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensed: 5.0.0 -> 5.0.4
Date: Wed, 28 May 2025 11:09:33 +0000
Message-ID: <411622.c2915912656@nixpkgs.nixlore.dev>
In-Reply-To: <411622@nixpkgs.nixlore.dev>
References: <411622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411622#issuecomment-2915912656
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you do anything special to get this to work? When I tried just putting `gem 'licensed'` into the `Gemfile` and running `bundle install && bundix` before, it failed in weird ways (missing dependencies - maybe I'm too inexperienced with ruby to know what's going on).

(I hope I have some time to review this properly soon…)
