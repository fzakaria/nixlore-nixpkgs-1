From: "gmacon" <gmacon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cwtch-ui: init at 1.15.0
Date: Wed, 16 Oct 2024 01:41:24 +0000
Message-ID: <320396.c2415553800@nixpkgs.nixlore.dev>
In-Reply-To: <320396@nixpkgs.nixlore.dev>
References: <320396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320396#issuecomment-2415553800
X-GitHub-Login: gmacon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having fixed the zenity error, I'm now running into an issue that, since upstream is targeting Flutter 3.22, I'm getting an error building with Flutter 3.24. Flutter 3.22 doesn't exist in the most recent `master`. This is starting to get annoying.
