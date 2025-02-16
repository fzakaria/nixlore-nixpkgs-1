From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 00:42:10 +0000
Message-ID: <360151.c2661167719@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#issuecomment-2661167719
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh dear it's worse than I thought. Here's an example where host-arch is completely missing for one copy of the NDK.
```xml
  <remotePackage path="ndk;16.1.4479499">
    <type-details xsi:type="generic:genericDetailsType"/>
    <revision>
      <major>16</major>
      <minor>1</minor>
      <micro>4479499</micro>
    </revision>
    <display-name>NDK (Side by side) 16.1.4479499</display-name>
    <uses-license ref="android-sdk-license"/>
    <channelRef ref="channel-0"/>
    <archives>
      <archive>
        <complete>
          <size>839630771</size>
          <checksum type="sha1">e51e615449b98c716cf912057e2682e75d55e2de</checksum>
          <url>android-ndk-r16b-darwin-aarch64.zip</url>
        </complete>
        <host-os>macosx</host-os>
        <host-arch>aarch64</host-arch>
      </archive>
      <archive>
        <complete>
          <size>839630771</size>
          <checksum type="sha1">e51e615449b98c716cf912057e2682e75d55e2de</checksum>
          <url>android-ndk-r16b-darwin-x86_64.zip</url>
        </complete>
        <host-os>macosx</host-os>
        <host-arch>x64</host-arch>
      </archive>
      <archive>
        <complete>
          <size>852525873</size>
          <checksum type="sha1">42aa43aae89a50d1c66c3f9fdecd676936da6128</checksum>
          <url>android-ndk-r16b-linux-x86_64.zip</url>
        </complete>
        <host-os>linux</host-os>
        <host-arch>x64</host-arch>
      </archive>
      <archive>
        <complete>
          <size>656720029</size>
          <checksum type="sha1">becaf3d445a4877ca1a9300a62f0934a4838c7fa</checksum>
          <url>android-ndk-r16b-windows-x86.zip</url>
        </complete>
        <host-os>windows</host-os>
        <host-arch>x86</host-arch>
      </archive>
      <archive>
        <complete>
          <size>723301086</size>
          <checksum type="sha1">f3f1909ed1052e98dda2c79d11c22f3da28daf25</checksum>
          <url>android-ndk-r16b-windows-x86_64.zip</url>
        </complete>
        <host-os>windows</host-os>
        <host-arch>x64</host-arch>
      </archive>
    </archives>
  </remotePackage>
  <remotePackage path="ndk;26.2.11394342">
    <type-details xsi:type="generic:genericDetailsType"/>
    <revision>
      <major>26</major>
      <minor>2</minor>
      <micro>11394342</micro>
    </revision>
    <display-name>NDK (Side by side) 26.2.11394342</display-name>
    <uses-license ref="android-sdk-license"/>
    <channelRef ref="channel-0"/>
    <archives>
      <archive>
        <complete>
          <size>983592055</size>
          <checksum type="sha1">ceb609baf514614015279b5eee7dffc859426952</checksum>
          <url>android-ndk-r26c-darwin.zip</url>
        </complete>
        <host-os>macosx</host-os>
      </archive>
      <archive>
        <complete>
          <size>668556021</size>
          <checksum type="sha1">7faebe2ebd3590518f326c82992603170f07c96e</checksum>
          <url>android-ndk-r26c-linux.zip</url>
        </complete>
        <host-os>linux</host-os>
      </archive>
      <archive>
        <complete>
          <size>660158794</size>
          <checksum type="sha1">f8c8aa6135241954461b2e3629cada4722e13ee7</checksum>
          <url>android-ndk-r26c-windows.zip</url>
        </complete>
        <host-os>windows</host-os>
      </archive>
    </archives>
  </remotePackage>
```
