From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix systemd-ssh changes
Date: Mon, 17 Mar 2025 03:44:42 +0000
Message-ID: <390565.r2689041872@nixpkgs.nixlore.dev>
In-Reply-To: <390565@nixpkgs.nixlore.dev>
References: <390565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390565#pullrequestreview-2689041872
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitely want the fix for the notify business if that's not supported by the openssh service.

The test changes to make the test do less and test less because of Hydra and specific present limitations makes me sad. Isn't there a way to mark something as not to be run in Hydra? I'd rather rely on those with beefy machines to test it out rather than just missing the coverage, especially when the test was as clear (in my view) as @NyCodeGHG's test was.
