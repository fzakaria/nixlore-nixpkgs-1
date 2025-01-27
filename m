From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.kdev-python: use current python3
Date: Mon, 27 Jan 2025 10:49:48 +0000
Message-ID: <376779.c2615418925@nixpkgs.nixlore.dev>
In-Reply-To: <376779@nixpkgs.nixlore.dev>
References: <376779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376779#issuecomment-2615418925
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cmake log suggests that it worked

```
kdev-python> -- Found KF5: success (found suitable version "5.116.0", minimum required is "5.78.0") found components: I18n ThreadWeaver TextEditor
kdev-python> -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY
kdev-python> -- Performing Test COMPILER_HAS_HIDDEN_VISIBILITY - Success
kdev-python> -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
kdev-python> -- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
kdev-python> -- Performing Test COMPILER_HAS_DEPRECATED_ATTR
kdev-python> -- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
kdev-python> -- The following OPTIONAL packages have been found:
kdev-python>
kdev-python>  * PythonInterp (required version >= 3.11)
kdev-python>
kdev-python> -- The following REQUIRED packages have been found:
kdev-python>
kdev-python>  * ECM (required version >= 5.78.0)
kdev-python>  * PythonLibs (required version == 3.12)
kdev-python>  * Qt5Test
kdev-python>  * Qt5 (required version >= 5.15.0)
kdev-python>  * KF5 (required version >= 5.78.0)
kdev-python>  * Qt5Core (required version >= 5.15.2)
kdev-python>  * Qt5Widgets (required version >= 5.15.2)
kdev-python>  * Qt5Gui (required version >= 5.15.2)
kdev-python>  * Gettext
kdev-python>  * KF5I18n (required version >= 5.116.0)
kdev-python>  * KF5ThreadWeaver (required version >= 5.91.0)
kdev-python>  * KDevPlatform (required version >= 5.7)
kdev-python>  * KDevelop (required version >= 5.7)
kdev-python>
kdev-python> -- Configuring done (9.3s)
kdev-python> -- Generating done (0.1s)
```
