From: "longregen" <longregen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n8n: fix build
Date: Wed, 24 Apr 2024 15:19:40 +0000
Message-ID: <306544.c2075200638@nixpkgs.nixlore.dev>
In-Reply-To: <306544@nixpkgs.nixlore.dev>
References: <306544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306544#issuecomment-2075200638
X-GitHub-Login: longregen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Blegh. I just realized it's way out of date, too. I can try updating it instead?

I tried but the amount of new dependencies (mostly langchain-community) is overwhelming. Particularly, [langchain-community](https://www.npmjs.com/package/@langchain/community) has about 80 dependencies out of date, including [faiss-node](https://www.npmjs.com/package/faiss-node) which uses a very ad-hoc mechanism to download binary blobs on `npm post-install`...

Thank you :heart: marsam for this PR!
