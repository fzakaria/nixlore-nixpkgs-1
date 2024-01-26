From: "mastermach50" <mastermach50@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Several issues with `cinny` and `cinny-desktop`
Date: Fri, 26 Jan 2024 06:14:29 +0000
Message-ID: <283756.c1911540061@nixpkgs.nixlore.dev>
In-Reply-To: <283756@nixpkgs.nixlore.dev>
References: <283756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283756#issuecomment-1911540061
X-GitHub-Login: mastermach50
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbsds Unfortunately none of these worked

Also I forgot to attach the errors shown in the screenshot so here they are
```console
GStreamer element autoaudiosink not found. Please install it

(WebKitWebProcess:4230): GLib-GObject-CRITICAL **: 11:44:08.071: invalid (NULL) pointer instance

(WebKitWebProcess:4230): GLib-GObject-CRITICAL **: 11:44:08.071: g_signal_connect_data: assertion 'G_TYPE_CHECK_INSTANCE (instance)' failed
```
