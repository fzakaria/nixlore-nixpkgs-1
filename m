From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-chrome: 127.0.6533.89 -> 127.0.6533.100, add darwin support
Date: Tue, 06 Aug 2024 12:59:49 +0000
Message-ID: <332229.c2271234765@nixpkgs.nixlore.dev>
In-Reply-To: <332229@nixpkgs.nixlore.dev>
References: <332229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332229#issuecomment-2271234765
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So the update-script seems fine to me now:

It won't actually run all the steps unless there is actually a update available. 

Here's how I reproduced the error by manually "reproducing" an outdated Chrome version, so there's a update available:

Set the darwin and Linux chrome version to a older one, like `124.140.8.120`, tinkered the hashes and Darwin URL for a bit. 

Then I ran the update script. 

Checked the error message and diff of the package.nix.
