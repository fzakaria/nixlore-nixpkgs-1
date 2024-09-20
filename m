From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Fri, 20 Sep 2024 05:30:14 +0000
Message-ID: <341219.c2362856683@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2362856683
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`env -i` unsets all the environment variables, you can try giving it more of those until it can run and/or crash. I'm mostly hoping to confirm it's something in your environment that's throwing it off.
