From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus-broker fails to start
Date: Tue, 30 Apr 2024 18:15:40 +0000
Message-ID: <302771.c2086384249@nixpkgs.nixlore.dev>
In-Reply-To: <302771@nixpkgs.nixlore.dev>
References: <302771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302771#issuecomment-2086384249
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SFrijters the warnings are probably related to #303078. Those can be safely ignored since the underlying issue (duplicate names) still persists on dbus. Dbus however doesn't log any duplicates and dbus-broker does. Dbus-broker is generally more verbose than dbus.

Yet sadly not verbose enough to tell me about actual errors. :)

At the moment maintaining my systems is not a hobby, and I just want them to work with a minimum of fuss. I was hoping there was something more obviously wrong that could be reproduced by others (like the `aarch64` version being buggy), but as it is I'd rather just consistently keep the old implementation that has never caused an issue for me across all my systems rather than dealing with intractable problems for some alleged benefits.
