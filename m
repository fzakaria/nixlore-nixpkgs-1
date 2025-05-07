From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/84] home-assistant: 2025.4.4 -> 2025.5.0
Date: Wed, 07 May 2025 18:42:04 +0000
Message-ID: <404653.c2859858887@nixpkgs.nixlore.dev>
In-Reply-To: <404653@nixpkgs.nixlore.dev>
References: <404653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404653#issuecomment-2859858887
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following things should be packaged in order to maintain support for all components we currently support:

* [x] googlemaps was replaced with [google-maps-routing](https://pypi.org/project/google-maps-routing/)
      cc @Scriptkiddi 
* [x] pymelcloud was replaced with [python-melcloud](https://pypi.org/project/python-melcloud/)
      cc @fabaff
