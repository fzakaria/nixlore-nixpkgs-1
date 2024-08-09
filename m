From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apache-directory-studio unable to run
Date: Fri, 09 Aug 2024 08:56:44 +0000
Message-ID: <333377.c2277482640@nixpkgs.nixlore.dev>
In-Reply-To: <333377@nixpkgs.nixlore.dev>
References: <333377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333377#issuecomment-2277482640
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried adding glib and swt. It helps, but it still fails for me:

```
$ ./result/bin/ApacheDirectoryStudio
SWT WebKitGDBus: error creating DBus server Error binding to address (GUnixSocketAddress): No such file or directory
SWT WebKit: error initializing DBus server, dBusServer == 0

(Apache Directory Studio:339942): GLib-GIO-CRITICAL **: 10:52:18.805: g_dbus_server_get_client_address: assertion 'G_IS_DBUS_SERVER (server)' failed
[...some more output before exiting...]
```

I looked a bit at strace output but haven't found the root cause.
