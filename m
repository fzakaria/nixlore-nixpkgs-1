From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cosmic-screenshot: Window capture crashes immediatelly
Date: Wed, 21 May 2025 17:21:23 +0000
Message-ID: <409441.c2898702042@nixpkgs.nixlore.dev>
In-Reply-To: <409441@nixpkgs.nixlore.dev>
References: <409441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409441#issuecomment-2898702042
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
method call time=1747846515.472445 sender=:1.49 -> destination=:1.191 serial=433 path=/org/freedesktop/portal/desktop; interface=org.freedesktop.impl.portal.Screenshot; m
ember=Screenshot
   object path "/org/freedesktop/portal/desktop/request/1_193/xxxxx_xxxxxxxxxx"
   string ""
   string ""
   array [
      dict entry(
         string "modal"
         variant             boolean true
      )
      dict entry(
         string "interactive"
         variant             boolean true
      )
   ]
signal time=1747846517.530636 sender=org.freedesktop.DBus -> destination=:1.191 serial=9 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string "org.freedesktop.impl.portal.desktop.cosmic"
signal time=1747846517.530663 sender=org.freedesktop.DBus -> destination=(null destination) serial=89 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string "org.freedesktop.impl.portal.desktop.cosmic"
   string ":1.191"
   string ""
signal time=1747846517.530693 sender=org.freedesktop.DBus -> destination=:1.191 serial=10 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameLost
   string ":1.191"
signal time=1747846517.530716 sender=org.freedesktop.DBus -> destination=(null destination) serial=90 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged
   string ":1.191"
   string ":1.191"
   string ""
error time=1747846517.530751 sender=org.freedesktop.DBus -> destination=:1.49 error_name=org.freedesktop.DBus.Error.NoReply reply_serial=433
   string "Message recipient disconnected from message bus without replying"
```

Looks like the portal is crashing after a screenshot is requested.
