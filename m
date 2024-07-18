From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add more frrouting smoke tests
Date: Thu, 18 Jul 2024 17:43:39 +0000
Message-ID: <280758.c2237152672@nixpkgs.nixlore.dev>
In-Reply-To: <280758@nixpkgs.nixlore.dev>
References: <280758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280758#issuecomment-2237152672
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's better to have 1 test per protocol, or to test all protocols in 1 test.
And if the latter, if cascading 5+ vms would be ok of if it's better to serialize the tests (e.g. with "specialisation").
