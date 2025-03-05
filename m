From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protobuf: 29.3 -> 30.1
Date: Wed, 05 Mar 2025 07:20:37 +0000
Message-ID: <387201.c2700073968@nixpkgs.nixlore.dev>
In-Reply-To: <387201@nixpkgs.nixlore.dev>
References: <387201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387201#issuecomment-2700073968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`grpc` is failing:
```
/build/source/src/compiler/node_plugin.cc:69:60: error: invalid initialization of reference of type 'const std::string&' {aka 'const std::__cxx11::basic_string<char>&'} from expression of type 'google::protobuf::internal::DescriptorStringView' {aka 'std::basic_string_view<char>'}
   69 |     std::string file_name = GetJSServiceFilename(file->name());
      |                                                  ~~~~~~~~~~^~
```
