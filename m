From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omada-software-controller: init at 6.3.0.45
Date: Mon, 24 Aug 2026 05:19:45 +0000
Message-ID: <345652.c5391048818@nixpkgs.nixlore.dev>
In-Reply-To: <345652@nixpkgs.nixlore.dev>
References: <345652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345652#issuecomment-5391048818
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello everyone, thanks for the positive feedback in any form. I think it's time to finish this PR and get it merged.

Thank you also @SuperSandro2000 for reviewing, I've addressed all your comments. Additionally I've upgraded the package to the latest version and also fixed the issue with the hard-coded versions in the patch file.

If anyone was still using this branch with version 5.15.20.18 of the controller and version 7.0 of MongoDB: It's possible to directly upgrade to 6.2.10.17 now included in this PR. However, the PR currently pulls in MongoDB 8.2 and the service start will fail at first.

I've used the following script to upgrade the MongoDB data to version 8.0 and from there, the next start of MongoDB 8.2 (and thus the Omada controller) will succeed: https://gist.github.com/pathob/8985347e401cd45c27e226457fac9436
