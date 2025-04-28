From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: patch to fix misclassification of some zip files
Date: Mon, 28 Apr 2025 11:43:50 +0000
Message-ID: <402318.c2834976159@nixpkgs.nixlore.dev>
In-Reply-To: <402318@nixpkgs.nixlore.dev>
References: <402318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402318#issuecomment-2834976159
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested and the zip files that I have are still problematic with this. They are returned as mimetype `application/octet-stream`. The only way to fix this for me, is to downgrade to 5.45. I also tried with latest master of `file/file`, but that doesn't change anything. So this is an open issue upstream, which I will try to report (not sure how, because I'm not sure whether I can reproduce it with a fake zip file).

So while this is not an issue with this PR, the question is whether the patch here will be enough - or you'd eventually run into the same problem that I have, @txkyel. Not sure whether downgrading would be an option, either.
