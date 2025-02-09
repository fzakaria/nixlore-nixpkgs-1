From: "beardhatcode" <beardhatcode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add Collabora Online
Date: Sun, 09 Feb 2025 22:47:07 +0000
Message-ID: <330708.c2646635422@nixpkgs.nixlore.dev>
In-Reply-To: <330708@nixpkgs.nixlore.dev>
References: <330708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330708#issuecomment-2646635422
X-GitHub-Login: beardhatcode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xzfc , thank you for implementing this. I tried to use the alias groups, but it did not work. I just wanted to know if it worked for you. Since from the docs these environment vars should only work for the docker image.

https://sdk.collaboraonline.com/docs/installation/CODE_Docker_image.html?highlight=aliasgroup1

Instead I think this part should actually be filled in:
https://github.com/CollaboraOnline/online/blob/96c54a4e7a066ca8a5787fa310632b8dbb9e6185/coolwsd.xml.in#L269C10-L289

Could you let me know if you are certain the alias groups work in your config, If not I'll likely start drawing up a PR to fill in the config file. :slightly_smiling_face:
