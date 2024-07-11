From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: pin to python311
Date: Thu, 11 Jul 2024 07:45:37 +0000
Message-ID: <325773.c2222259029@nixpkgs.nixlore.dev>
In-Reply-To: <325773@nixpkgs.nixlore.dev>
References: <325773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325773#issuecomment-2222259029
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

distutils got removed in Python 3.12. probably the best thing to do is to read upstreams changelog and as soon as they mention python 3.12 support, we switch to that.
