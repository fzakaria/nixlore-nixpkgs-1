From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krb5: binary krb5-config is missing from final package
Date: Thu, 14 Nov 2024 14:18:06 +0000
Message-ID: <355915.c2476471288@nixpkgs.nixlore.dev>
In-Reply-To: <355915@nixpkgs.nixlore.dev>
References: <355915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355915#issuecomment-2476471288
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried to also install `krb5.dev` and it worked. `krb5-config` is now available. Thanks!

```bash
❯ krb5-config
Usage: /run/current-system/sw/bin/krb5-config [OPTIONS] [LIBRARIES]
Options:
        [--help]          Help
        [--all]           Display version, vendor, and various values
        [--version]       Version information
        [--vendor]        Vendor information
        [--prefix]        Kerberos installed prefix
        [--exec-prefix]   Kerberos installed exec_prefix
        [--defccname]     Show built-in default ccache name
        [--defktname]     Show built-in default keytab name
        [--defcktname]    Show built-in default client keytab name
        [--cflags]        Compile time CFLAGS
        [--libs]          List libraries required to link [LIBRARIES]
Libraries:
        krb5              Kerberos 5 application
        gssapi            GSSAPI application with Kerberos 5 bindings
        gssrpc            GSSAPI RPC application
        kadm-client       Kadmin client
        kadm-server       Kadmin server
        kdb               Application that accesses the kerberos database
```
