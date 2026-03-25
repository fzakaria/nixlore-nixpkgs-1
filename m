From: "umair9747" <umair9747@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bucketloot: init at 2.0
Date: Wed, 25 Mar 2026 12:48:51 +0000
Message-ID: <381907.c4126346408@nixpkgs.nixlore.dev>
In-Reply-To: <381907@nixpkgs.nixlore.dev>
References: <381907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381907#issuecomment-4126346408
X-GitHub-Login: umair9747
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fabaff @ethancedwards8 hello guys, i am the original tool developer! I recommend building the package/image from the latest build which removes the need for blacklist files etc since now all the signatures and entries are natively embedded within the binary so this should solve the missing file error.
