From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/modules: Reject extra attributes on properties
Date: Tue, 01 Apr 2025 13:45:46 +0000
Message-ID: <394852.r2732756194@nixpkgs.nixlore.dev>
In-Reply-To: <394852@nixpkgs.nixlore.dev>
References: <394852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394852#pullrequestreview-2732756194
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking lgtm to me.

Would be nicer to throw a better error message if an unsuppported propery is passed.
`Attribute not found` isn't quite describing the error if a person run into this error.
