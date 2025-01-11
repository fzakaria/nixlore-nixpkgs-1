From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ejabberd: unpin erlang
Date: Sat, 11 Jan 2025 11:37:47 +0000
Message-ID: <371148.c2585211981@nixpkgs.nixlore.dev>
In-Reply-To: <371148@nixpkgs.nixlore.dev>
References: <371148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371148#issuecomment-2585211981
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error is slightly different

```
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in function  json:do_encode/2 (json.erl, line 201)                                                 
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from misc:json_encode_with_kv_lists/1 (/build/source/src/misc.erl, line 143)               
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from mod_matrix_gw:sign_json/2 (/build/source/src/mod_matrix_gw.erl, line 722)             
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from mod_matrix_gw:process/2 (/build/source/src/mod_matrix_gw.erl, line 76)                
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from ejabberd_http:process/2 (/build/source/src/ejabberd_http.erl, line 378)               
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from ejabberd_http:process_request/1 (/build/source/src/ejabberd_http.erl, line 508)       
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from ejabberd_http:process_header/2 (/build/source/src/ejabberd_http.erl, line 297)        
Jan 11 18:34:05 olisbokollix ejabberdctl[536642]:       in call from ejabberd_http:parse_headers/1 (/build/source/src/ejabberd_http.erl, line 222)    
```

We can see it is called from the new code.
