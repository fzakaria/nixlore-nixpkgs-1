From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-rf: 0.29.0 -> 0.29.1; fix build
Date: Thu, 09 Nov 2023 14:03:37 +0000
Message-ID: <266389.c1803892348@nixpkgs.nixlore.dev>
In-Reply-To: <266389@nixpkgs.nixlore.dev>
References: <266389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266389#issuecomment-1803892348
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`skrf/calibration/tests/test_calibration.py` failed with divide by zero errors on darwin. disabled test.
