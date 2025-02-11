From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 287 -> 288
Date: Tue, 11 Feb 2025 12:39:41 +0000
Message-ID: <380217.c2650705915@nixpkgs.nixlore.dev>
In-Reply-To: <380217@nixpkgs.nixlore.dev>
References: <380217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380217#issuecomment-2650705915
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure is really weird. When building an older version of package and running diffoscope on the files it doesn't report the mode difference but when building the tests it does. It always reports the difference when the files are placed inside a directory. I have really no clue where the issue is, maybe python compiler or based on some ambient packages? Going to ignore it for now
