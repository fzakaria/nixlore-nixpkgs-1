From: "xlambein" <xlambein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: reduce closure size when using extra components
Date: Fri, 22 Mar 2024 07:22:01 +0000
Message-ID: <297933.c2014496466@nixpkgs.nixlore.dev>
In-Reply-To: <297933@nixpkgs.nixlore.dev>
References: <297933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297933#issuecomment-2014496466
X-GitHub-Login: xlambein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is great, I'm glad you managed to solve this problem. The PR looks good to me :-) I do have a question out of curiosity, as I've never seen this before:
```sh
sed -i ';' $out/google-cloud-sdk/bin/.gcloud-wrapped
```
What does this `sed` command do exactly?
