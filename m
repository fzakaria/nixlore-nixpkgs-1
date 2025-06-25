From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst_all_1.gstreamer: gir files don't include all methods
Date: Wed, 25 Jun 2025 16:34:20 +0000
Message-ID: <419872.c3005420970@nixpkgs.nixlore.dev>
In-Reply-To: <419872@nixpkgs.nixlore.dev>
References: <419872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419872#issuecomment-3005420970
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should not bindings use `gst_mini_object_ref` instead?
