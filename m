From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] copycat: init at 001
Date: Fri, 06 Sep 2024 18:17:01 +0000
Message-ID: <340103.r2286910512@nixpkgs.nixlore.dev>
In-Reply-To: <340103@nixpkgs.nixlore.dev>
References: <340103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340103#pullrequestreview-2286910512
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This builds and looks fine, but when I run it in a small-ish git repo I do seem to get a lot of broken pipe errors: https://gist.github.com/eclairevoyant/cc9771406a86c71b78eddbeb241350d5

Also it seems to be copying the files in `.git`, is that expected?
