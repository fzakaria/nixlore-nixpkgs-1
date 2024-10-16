From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dolphin doesn't show all (WEBP) image previews
Date: Wed, 16 Oct 2024 16:01:22 +0000
Message-ID: <345723.c2417266083@nixpkgs.nixlore.dev>
In-Reply-To: <345723@nixpkgs.nixlore.dev>
References: <345723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345723#issuecomment-2417266083
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Qt 6.8 broke things wrt plugin discovery: https://bugreports.qt.io/browse/QTBUG-130109

We have a patch and I'll send it to staging-next once it's merged upstream.
