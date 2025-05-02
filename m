From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] high-tide: init at 0-unstable-2025-05-01
Date: Fri, 02 May 2025 13:53:47 +0000
Message-ID: <385427.c2847267534@nixpkgs.nixlore.dev>
In-Reply-To: <385427@nixpkgs.nixlore.dev>
References: <385427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385427#issuecomment-2847267534
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> runs fine, does print error about libsoup tho
> 
> ```
> (gst-plugin-scanner:548847): libsoup-ERROR **: 21:15:19.270: libsoup3 symbols detected. Using libsoup2 and libsoup3 in the same process is not supported.
> ```

treewide libsoup updates in staging fixes this iirc
